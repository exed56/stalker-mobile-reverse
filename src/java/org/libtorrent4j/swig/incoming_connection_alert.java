package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class incoming_connection_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.incoming_connection_alert_priority_get());
    public static final int alert_type = libtorrent_jni.incoming_connection_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.incoming_connection_alert_static_category_get(), false);

    protected incoming_connection_alert(long j, boolean z) {
        super(libtorrent_jni.incoming_connection_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(incoming_connection_alert incoming_connection_alertVar) {
        if (incoming_connection_alertVar == null) {
            return 0L;
        }
        return incoming_connection_alertVar.swigCPtr;
    }

    protected static long swigRelease(incoming_connection_alert incoming_connection_alertVar) {
        if (incoming_connection_alertVar == null) {
            return 0L;
        }
        if (!incoming_connection_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = incoming_connection_alertVar.swigCPtr;
        incoming_connection_alertVar.swigCMemOwn = false;
        incoming_connection_alertVar.delete();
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
                libtorrent_jni.delete_incoming_connection_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.incoming_connection_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.incoming_connection_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.incoming_connection_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.incoming_connection_alert_message(this.swigCPtr, this);
    }

    public void setSocket_type(socket_type_t socket_type_tVar) {
        libtorrent_jni.incoming_connection_alert_socket_type_set(this.swigCPtr, this, socket_type_tVar.swigValue());
    }

    public socket_type_t getSocket_type() {
        return socket_type_t.swigToEnum(libtorrent_jni.incoming_connection_alert_socket_type_get(this.swigCPtr, this));
    }

    public tcp_endpoint get_endpoint() {
        return new tcp_endpoint(libtorrent_jni.incoming_connection_alert_get_endpoint(this.swigCPtr, this), true);
    }
}
