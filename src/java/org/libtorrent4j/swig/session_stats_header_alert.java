package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class session_stats_header_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.session_stats_header_alert_priority_get());
    public static final int alert_type = libtorrent_jni.session_stats_header_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.session_stats_header_alert_static_category_get(), false);

    protected session_stats_header_alert(long j, boolean z) {
        super(libtorrent_jni.session_stats_header_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(session_stats_header_alert session_stats_header_alertVar) {
        if (session_stats_header_alertVar == null) {
            return 0L;
        }
        return session_stats_header_alertVar.swigCPtr;
    }

    protected static long swigRelease(session_stats_header_alert session_stats_header_alertVar) {
        if (session_stats_header_alertVar == null) {
            return 0L;
        }
        if (!session_stats_header_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = session_stats_header_alertVar.swigCPtr;
        session_stats_header_alertVar.swigCMemOwn = false;
        session_stats_header_alertVar.delete();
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
                libtorrent_jni.delete_session_stats_header_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.session_stats_header_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.session_stats_header_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.session_stats_header_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.session_stats_header_alert_message(this.swigCPtr, this);
    }
}
