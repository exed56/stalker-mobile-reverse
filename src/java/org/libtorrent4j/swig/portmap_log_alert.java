package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class portmap_log_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.portmap_log_alert_priority_get());
    public static final int alert_type = libtorrent_jni.portmap_log_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.portmap_log_alert_static_category_get(), false);

    protected portmap_log_alert(long j, boolean z) {
        super(libtorrent_jni.portmap_log_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(portmap_log_alert portmap_log_alertVar) {
        if (portmap_log_alertVar == null) {
            return 0L;
        }
        return portmap_log_alertVar.swigCPtr;
    }

    protected static long swigRelease(portmap_log_alert portmap_log_alertVar) {
        if (portmap_log_alertVar == null) {
            return 0L;
        }
        if (!portmap_log_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = portmap_log_alertVar.swigCPtr;
        portmap_log_alertVar.swigCMemOwn = false;
        portmap_log_alertVar.delete();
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
                libtorrent_jni.delete_portmap_log_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.portmap_log_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.portmap_log_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.portmap_log_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.portmap_log_alert_message(this.swigCPtr, this);
    }

    public portmap_transport getMap_transport() {
        return portmap_transport.swigToEnum(libtorrent_jni.portmap_log_alert_map_transport_get(this.swigCPtr, this));
    }

    public String log_message() {
        return libtorrent_jni.portmap_log_alert_log_message(this.swigCPtr, this);
    }
}
