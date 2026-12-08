package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class external_ip_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.external_ip_alert_priority_get());
    public static final int alert_type = libtorrent_jni.external_ip_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.external_ip_alert_static_category_get(), false);

    protected external_ip_alert(long j, boolean z) {
        super(libtorrent_jni.external_ip_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(external_ip_alert external_ip_alertVar) {
        if (external_ip_alertVar == null) {
            return 0L;
        }
        return external_ip_alertVar.swigCPtr;
    }

    protected static long swigRelease(external_ip_alert external_ip_alertVar) {
        if (external_ip_alertVar == null) {
            return 0L;
        }
        if (!external_ip_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = external_ip_alertVar.swigCPtr;
        external_ip_alertVar.swigCMemOwn = false;
        external_ip_alertVar.delete();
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
                libtorrent_jni.delete_external_ip_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.external_ip_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.external_ip_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.external_ip_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.external_ip_alert_message(this.swigCPtr, this);
    }

    public address get_external_address() {
        return new address(libtorrent_jni.external_ip_alert_get_external_address(this.swigCPtr, this), true);
    }
}
