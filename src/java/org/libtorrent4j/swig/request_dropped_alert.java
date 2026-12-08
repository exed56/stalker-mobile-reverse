package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class request_dropped_alert extends peer_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.request_dropped_alert_priority_get());
    public static final int alert_type = libtorrent_jni.request_dropped_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.request_dropped_alert_static_category_get(), false);

    protected request_dropped_alert(long j, boolean z) {
        super(libtorrent_jni.request_dropped_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(request_dropped_alert request_dropped_alertVar) {
        if (request_dropped_alertVar == null) {
            return 0L;
        }
        return request_dropped_alertVar.swigCPtr;
    }

    protected static long swigRelease(request_dropped_alert request_dropped_alertVar) {
        if (request_dropped_alertVar == null) {
            return 0L;
        }
        if (!request_dropped_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = request_dropped_alertVar.swigCPtr;
        request_dropped_alertVar.swigCMemOwn = false;
        request_dropped_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.peer_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.peer_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_request_dropped_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.request_dropped_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.request_dropped_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.request_dropped_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.peer_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.request_dropped_alert_message(this.swigCPtr, this);
    }

    public int getBlock_index() {
        return libtorrent_jni.request_dropped_alert_block_index_get(this.swigCPtr, this);
    }

    public int getPiece_index() {
        return libtorrent_jni.request_dropped_alert_piece_index_get(this.swigCPtr, this);
    }
}
