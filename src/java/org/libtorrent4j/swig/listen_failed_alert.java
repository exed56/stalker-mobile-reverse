package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class listen_failed_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.listen_failed_alert_priority_get());
    public static final int alert_type = libtorrent_jni.listen_failed_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.listen_failed_alert_static_category_get(), false);

    protected listen_failed_alert(long j, boolean z) {
        super(libtorrent_jni.listen_failed_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(listen_failed_alert listen_failed_alertVar) {
        if (listen_failed_alertVar == null) {
            return 0L;
        }
        return listen_failed_alertVar.swigCPtr;
    }

    protected static long swigRelease(listen_failed_alert listen_failed_alertVar) {
        if (listen_failed_alertVar == null) {
            return 0L;
        }
        if (!listen_failed_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = listen_failed_alertVar.swigCPtr;
        listen_failed_alertVar.swigCMemOwn = false;
        listen_failed_alertVar.delete();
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
                libtorrent_jni.delete_listen_failed_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.listen_failed_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.listen_failed_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.listen_failed_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.listen_failed_alert_message(this.swigCPtr, this);
    }

    public String listen_interface() {
        return libtorrent_jni.listen_failed_alert_listen_interface(this.swigCPtr, this);
    }

    public error_code getError() {
        long listen_failed_alert_error_get = libtorrent_jni.listen_failed_alert_error_get(this.swigCPtr, this);
        if (listen_failed_alert_error_get == 0) {
            return null;
        }
        return new error_code(listen_failed_alert_error_get, false);
    }

    public void setOp(operation_t operation_tVar) {
        libtorrent_jni.listen_failed_alert_op_set(this.swigCPtr, this, operation_tVar.swigValue());
    }

    public operation_t getOp() {
        return operation_t.swigToEnum(libtorrent_jni.listen_failed_alert_op_get(this.swigCPtr, this));
    }

    public int getPort() {
        return libtorrent_jni.listen_failed_alert_port_get(this.swigCPtr, this);
    }

    public address get_address() {
        return new address(libtorrent_jni.listen_failed_alert_get_address(this.swigCPtr, this), true);
    }

    public int get_socket_type() {
        return libtorrent_jni.listen_failed_alert_get_socket_type(this.swigCPtr, this);
    }
}
