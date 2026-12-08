package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class dht_direct_response_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.dht_direct_response_alert_priority_get());
    public static final int alert_type = libtorrent_jni.dht_direct_response_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.dht_direct_response_alert_static_category_get(), false);

    protected dht_direct_response_alert(long j, boolean z) {
        super(libtorrent_jni.dht_direct_response_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(dht_direct_response_alert dht_direct_response_alertVar) {
        if (dht_direct_response_alertVar == null) {
            return 0L;
        }
        return dht_direct_response_alertVar.swigCPtr;
    }

    protected static long swigRelease(dht_direct_response_alert dht_direct_response_alertVar) {
        if (dht_direct_response_alertVar == null) {
            return 0L;
        }
        if (!dht_direct_response_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = dht_direct_response_alertVar.swigCPtr;
        dht_direct_response_alertVar.swigCMemOwn = false;
        dht_direct_response_alertVar.delete();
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
                libtorrent_jni.delete_dht_direct_response_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.dht_direct_response_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.dht_direct_response_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.dht_direct_response_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.dht_direct_response_alert_message(this.swigCPtr, this);
    }

    public void setUserdata(client_data_t client_data_tVar) {
        libtorrent_jni.dht_direct_response_alert_userdata_set(this.swigCPtr, this, client_data_t.getCPtr(client_data_tVar), client_data_tVar);
    }

    public client_data_t getUserdata() {
        long dht_direct_response_alert_userdata_get = libtorrent_jni.dht_direct_response_alert_userdata_get(this.swigCPtr, this);
        if (dht_direct_response_alert_userdata_get == 0) {
            return null;
        }
        return new client_data_t(dht_direct_response_alert_userdata_get, false);
    }

    public bdecode_node response() {
        return new bdecode_node(libtorrent_jni.dht_direct_response_alert_response(this.swigCPtr, this), true);
    }

    public udp_endpoint get_endpoint() {
        return new udp_endpoint(libtorrent_jni.dht_direct_response_alert_get_endpoint(this.swigCPtr, this), true);
    }
}
